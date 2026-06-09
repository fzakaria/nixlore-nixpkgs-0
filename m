From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slack-cli-official: init at 4.2.0
Date: Tue, 09 Jun 2026 22:54:22 +0000
Message-ID: <529438.rc3384348730@nixpkgs.nixlore.dev>
In-Reply-To: <529438.patch.06e2d18dd9ff@nixpkgs.nixlore.dev>
References: <529438@nixpkgs.nixlore.dev> <529438.patch.06e2d18dd9ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529438#discussion_r3384348730
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slack-cli-official/package.nix b/pkgs/by-name/sl/slack-cli-official/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  '';
> +
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +
> +  meta = {
> +    description = "Official Slack developer CLI";
> +    homepage = "https://docs.slack.dev/tools/slack-cli/";

```suggestion
    homepage = "https://docs.slack.dev/tools/slack-cli/";
    downloadPage = "https://github.com/slackapi/slack-cli";
```
could you perhaps add this? thanks!
