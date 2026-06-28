From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bootstrap rust
Date: Sun, 28 Jun 2026 15:40:59 +0000
Message-ID: <528074.c4826583574@nixpkgs.nixlore.dev>
In-Reply-To: <528074@nixpkgs.nixlore.dev>
References: <528074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528074#issuecomment-4826583574
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Regarding @Winters comment, yes, this was done with AI, 2 models. I have not pushed an update containing updated comments because I noticed the perfermance regression I wanted to address first. My last PR had my lines. I will also do a PR soon, so agents behave accordingly !
>
> > I'm doubtful that this doesn't add any maintainance burden to the LLVM team(cc @emilazy for info on this) and also as I said, your hardware is more powerful than most so i doubt that compilation will be as fast as you think it will be.
> > Plus, due to nix's model, even if this bootstrap doesn't change, many things around it can so there's going to be recompilation more than you assume. I'm concerned about the impact of these changes without considering the drawbacks and tradeoffs, not to mention how it feels like my questions aren't being answered.
>
> If mrustc falls behind much, I will call this command:
>
> ```shell
> poelzi@nova …Projects/tix/tixim-stable on  stable [$?] is 📦 v0.1.0 via 🦀 with 🐃 v1.70.0 via ☃️ impure shell nix-shell-env
> ❯ tix workflows submit ../vx-maintainer/workflows/vx-specs-specify/default.nix --follow -- \
>     --source-repo=~/Projects/mrustc \
>     --feature-slug="update-rust-base" \
>     --help
> 2026-06-25T22:22:31.239304Z  INFO tix::workflows: Evaluating Nix workflow definition path=../vx-maintainer/workflows/vx-specs-specify/default.nix
> nix: error: cannot evaluate a function that has an argument without a value ('pkgs')
>        Nix attempted to evaluate a function as a top level expression; in
> Workflow: vx-specs-specify
>   vx-specs stage: discovery-gated specify (writes spec.md + requirements checklist).
>   Steps: 0
> 
> Arguments:
>   source-repo: directory (required) - Project repository (transparent rw mount; vx-meta orphan branch lives here).
>     mount: ? (rw)
>   spec-id: str (required) - vx-meta specs/<id> to drive (allocated by the lifecycle's register-spec step or the operator).
>   feature-slug: str - Human slug for the feature (used in prompt + reports).
>     default: ""
>   mission: enum - Spec-kitty mission: software-dev | research | documentation.
>     default: "software-dev"
>     constraints: values=[software-dev, research, documentation]
>   specifier-harness: enum - ACP harness for the specifier agent.
>     default: "opencode"
>     constraints: values=[opencode, claude-code, vtcode]
>   specifier-model: str - Specifier model (gateway-served name or native).
>     default: "openai/gpt-5.5"
>   Cross-field validation: <rhai script>
> 
> poelzi@nova …Projects/tix/tixim-stable on  stable [$?] is 📦 v0.1.0 via 🦀 with 🐃 v1.70.0 via ☃️ impure shell nix-shell-env took 7s
> ❯ tix workflows submit ../vx-maintainer/workflows/vx-specs-specify/default.nix --follow -- \
>     --source-repo=~/Projects/mrustc \
>     --feature-slug="update-rust-base" \
>     "Rebase mrustc so it is able to compile a newer rust version"
> ```
>
> I will then send you a link in form of `tix:[iroh address]:[uuid]` you can use to observe the development in realtime.
>
> Some of those recipes already do magic... took me over half a year to build.
>
> I have implemented an absolute novel and brilliant combination of mpc crytography networks and fully decentralized network in which each one party can be hacked without success. Nobody has the release key, everything is verified by multiple parties. You can mix match and compose everything, exports, steps, subsystems. Everything are highly isolated containers build from composed nix derivates in a global super cluster :) You can share resources and enforce that only software build by the most secure build system is ever run.
>
> Technically I'm combining nix, sui, walrus, ika, seal, (nautilus), iroh with a lot of other tools and features together and the result is magic.
>
> I really would need compiler safety and can't rely on github CI.

I don't know what you're talking about but this sounds like slop. Disappointing you think that this would be an actually useful contribution, but I think it's clear that this isn't productive at this point. Doing whatever it is you're saying should be done is just ridiculous. While it's inherently funny to laugh at stuff like this, I'm closing this thread because it's clearly not a useful contribution at this point in time, not to mention how you continually failed to answer critical questions from myself as well as others who have expressed concerns and issues around this.
