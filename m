From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Waterfox: init 6.6.3
Date: Fri, 03 Oct 2025 11:11:41 +0000
Message-ID: <448095.rc2401554798@nixpkgs.nixlore.dev>
In-Reply-To: <448095.rc2400419615@nixpkgs.nixlore.dev>
References: <448095@nixpkgs.nixlore.dev> <448095.rc2400419615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448095#discussion_r2401554798
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waterfox/package.nix b/pkgs/by-name/wa/waterfox/package.nix
> @@ -0,0 +1,210 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Privacy-focused, multi-platform web browser";
> +    homepage = "https://www.waterfox.net/";
> +    license = lib.licenses.mpl20;
> +    platforms = [ "x86_64-linux" ];
> +    maintainers = with lib.maintainers; [

> I'm just curious how much of a burden the automated PRs would actually create for committers if the maintenance work is fully automated.

Unfortunately, I do not have merge permissions here, so I am unable to help you with that step.

The primary bottleneck is not the creation of PRs, but ensuring they are merged in a timely manner. Due to the high volume of contributions, it is common for PRs to stall for weeks or months. This rule was implemented specifically to ensure that updates have the necessary oversight to be merged as quickly as possible.
