From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mihomo-tui: init at 0.2.2
Date: Fri, 16 Jan 2026 06:19:13 +0000
Message-ID: <480592.rc2697138136@nixpkgs.nixlore.dev>
In-Reply-To: <480592.patch.f4482bbc8fdb@nixpkgs.nixlore.dev>
References: <480592@nixpkgs.nixlore.dev> <480592.patch.f4482bbc8fdb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480592#discussion_r2697138136
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mihomo-tui/package.nix b/pkgs/by-name/mi/mihomo-tui/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  meta = {
> +    description = "A simple TUI dashboard for monitoring and managing Mihomo via its REST API";
> +    homepage = "https://github.com/potoo0/mihomo-tui";
> +    changelog = "https://github.com/potoo0/mihomo-tui/blob/${src.rev}/CHANGELOG.md";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [
> +      Oops418

Maintainer handle 'Oops418' appears inconsistent with nixpkgs convention. Maintainer handles in nixpkgs typically use lowercase letters with hyphens (e.g., 'oops418' or similar). Verify that this handle exists in maintainers/maintainer-list.nix and matches the expected format.
```suggestion
      oops418
```
