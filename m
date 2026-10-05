From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openbao-agent: init
Date: Mon, 05 Oct 2026 10:24:10 +0000
Message-ID: <557353.rc4182959999@nixpkgs.nixlore.dev>
In-Reply-To: <557353.patch.376babb2a30f@nixpkgs.nixlore.dev>
References: <557353@nixpkgs.nixlore.dev> <557353.patch.376babb2a30f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557353#discussion_r4182959999
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
> @@ -24,6 +24,8 @@
> 
> +- [openbao-agent](https://openbao.org/docs/agent/), the agent side of OpenBao, rendering templated secrets to disk and reacting to a re-render. Available as [services.openbao-agent](#opt-services.openbao-agent.instances).

```suggestion
- [openbao-agent](https://openbao.org/docs/agent-and-proxy/agent/), a client daemon that authenticates to OpenBao and renders secrets to files via templates. Available as [services.openbao-agent](#opt-services.openbao-agent.instances).
```
broken link + possible improvement for clarity
