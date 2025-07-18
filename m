From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] azure-pipelines-agent: init at v4.272.0
Date: Fri, 18 Jul 2025 09:18:53 +0000
Message-ID: <426308.rc2215544825@nixpkgs.nixlore.dev>
In-Reply-To: <426308.patch.25a901c9f63e@nixpkgs.nixlore.dev>
References: <426308@nixpkgs.nixlore.dev> <426308.patch.25a901c9f63e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426308#discussion_r2215544825
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/az/azure-pipelines-agent/package.nix b/pkgs/by-name/az/azure-pipelines-agent/package.nix
> @@ -0,0 +1,262 @@
> [...]
> +      The Azure Pipelines Agent is a self-hosted agent that you can use to run
> +      jobs from Azure Pipelines. It connects to Azure DevOps Services or
> +      Azure DevOps Server to receive and execute build and deployment jobs.
> +    '';
> +    homepage = "https://github.com/Microsoft/azure-pipelines-agent";
> +    license = licenses.mit;
> +    maintainers = with lib.maintainers; [
> +      rudesome

the eval fails because you don't have a maintainer entry. see the docs how to add yourself
