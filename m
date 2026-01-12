From: "samfundev" <samfundev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grayjay: confirm update url can/should pin `refs/tags/v10`
Date: Mon, 12 Jan 2026 18:30:00 +0000
Message-ID: <479321.c3739915190@nixpkgs.nixlore.dev>
In-Reply-To: <479321@nixpkgs.nixlore.dev>
References: <479321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479321#issuecomment-3739915190
X-GitHub-Login: samfundev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have rolled the package back to v10 and can confirm that it updates to the latest version using `nix-shell maintainers/scripts/update.nix --argstr package
 grayjay`. You can also see that nix-update [doesn't use that sha query parameter](https://github.com/Mic92/nix-update/blob/3ea1cb1a92b801dea7419505c918116b5ef0fd49/nix_update/version/gitlab.py#L18).
