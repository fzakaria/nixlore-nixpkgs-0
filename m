From: "cmdorexe" <cmdorexe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Waterfox: init 6.6.3
Date: Fri, 03 Oct 2025 03:38:16 +0000
Message-ID: <448095.rc2400694351@nixpkgs.nixlore.dev>
In-Reply-To: <448095.rc2400419615@nixpkgs.nixlore.dev>
References: <448095@nixpkgs.nixlore.dev> <448095.rc2400419615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448095#discussion_r2400694351
X-GitHub-Login: cmdorexe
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

@iedame, many thanks for the clarification and the suggestion about NUR - that's may really helpful context.

I understand the requirement for a committer as a co-maintainer. Given that I'm willing to do the heavy lifting of maintenance and build robust automation, would you be open to becoming the committer for this package? I would handle all the regular maintenance work, including:
a.)Building and testing the GitHub Actions workflow for automatic updates. (about 2-3 weeks for public release)
b.)Monitoring new releases and security patches according to the Waterfox release schedule.
c.)Handling user issues and bug reports for waterfox. (please mention me for these)
d.)You would primarily just need to merge the occasional automated PR.

If that's not feasible for you, I completely understand - NUR remains a good fallback option. I'm just curious how much of a burden the automated PRs would actually create for committers if the maintenance work is fully automated.

Either way, I appreciate your guidance on this! My best regards.
