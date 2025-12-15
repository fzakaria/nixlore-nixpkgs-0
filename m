From: "koibtw" <koibtw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vex-tui: init at 2.0.1
Date: Mon, 15 Dec 2025 22:00:03 +0000
Message-ID: <471120.rc2621003298@nixpkgs.nixlore.dev>
In-Reply-To: <471120.patch.44751112653e@nixpkgs.nixlore.dev>
References: <471120@nixpkgs.nixlore.dev> <471120.patch.44751112653e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471120#discussion_r2621003298
X-GitHub-Login: koibtw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vex-tui/package.nix b/pkgs/by-name/ve/vex-tui/package.nix

looks like github's suggestion preview is broken again :sob:
please add a newline between `version` and `src` for readability

```suggestion
  version = "2.0.1";

  src = fetchFromGitHub {
```
