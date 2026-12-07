From: "yueyinqiu" <yueyinqiu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proxy-switchboard-server/client: init at 0.3.1
Date: Mon, 07 Dec 2026 05:31:18 +0000
Message-ID: <595568.rc4821260641@nixpkgs.nixlore.dev>
In-Reply-To: <595568.rc4819069344@nixpkgs.nixlore.dev>
References: <595568@nixpkgs.nixlore.dev> <595568.rc4819069344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595568#discussion_r4821260641
X-GitHub-Login: yueyinqiu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proxy-switchboard-client/package.nix b/pkgs/by-name/pr/proxy-switchboard-client/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +buildDotnetModule (finalAttrs: {
> +  pname = "proxy-switchboard-client";
> +  version = "0.3.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "yueyinqiu";
> +    repo = "ProxySwitchboard";
> +    rev = "v${finalAttrs.version}";

Sorry, I forgot about that again. It's been fixed.
