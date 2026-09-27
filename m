From: "samfundev" <samfundev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grayjay: confirm update url can/should pin `refs/tags/v10`
Date: Sun, 27 Sep 2026 00:18:01 +0000
Message-ID: <479321.c5851205618@nixpkgs.nixlore.dev>
In-Reply-To: <479321@nixpkgs.nixlore.dev>
References: <479321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479321#issuecomment-5851205618
X-GitHub-Login: samfundev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Stroopwafe1 This is actually a problem with how we're building grayjay. Grayjay's linux build script sets the version number when building and we're not doing this. So the UI is incorrect, even though it did build the right version. I've made a PR to fix this: #567292
