From: "snifexx" <snifexx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hare: modified hook: added support for tools; hare-update: init at 0.26.0.0
Date: Tue, 30 Jun 2026 12:49:51 +0000
Message-ID: <536666.rc3498827229@nixpkgs.nixlore.dev>
In-Reply-To: <536666.rc3494662989@nixpkgs.nixlore.dev>
References: <536666@nixpkgs.nixlore.dev> <536666.rc3494662989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536666#discussion_r3498827229
X-GitHub-Login: snifexx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/haretoolshook/package.nix b/pkgs/by-name/ha/haretoolshook/package.nix
> @@ -0,0 +1,16 @@
> [...]
> +makeSetupHook {
> +  name = "hare-tools-hook";
> +  propagatedBuildInputs = [ hareHook ];
> +  __structuredAttrs = true;
> +  meta = {
> +    description = "Setup hook for the Hare tools";
> +    maintainers = with lib.maintainers; [ snifexx ];
> +    inherit (hareHook.meta) badPlatforms platforms;

Again, since I'm a first time committer I used other packages as examples. I saw hareHook did the same thing for hare so just to be sure I did the same. Thanks for the input!
