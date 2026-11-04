From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] maintainers/teams: document evolution and split of cuda team
Date: Wed, 04 Nov 2026 23:24:50 +0000
Message-ID: <583373.rc4474624841@nixpkgs.nixlore.dev>
In-Reply-To: <583373.patch.e00d0cf73920@nixpkgs.nixlore.dev>
References: <583373@nixpkgs.nixlore.dev> <583373.patch.e00d0cf73920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583373#discussion_r4474624841
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
> @@ -181,6 +181,20 @@ with lib.maintainers;
>  
>    cuda = {
>      github = "cuda-maintainers";
> +    members = [
> +      connorbaker
> +      GaetanLepage

CC @NixOS/cuda-maintainers cuda-ng  maintainers, idk if you still want to be part of the same _Nixpkgs_ team. I presume that you want a team without me.

But seeing as you also want to radically change the Team's mission and make it CUDA-specific instead of general HPC/SciComp/GPGPU, this means you will have to abandon the "Nixpkgs CUDA" brand, the `lib.teams.cuda` name, and the `@NixOS/cuda-maintainers` tag. In that case, you still haven't told me what you would like to be named. I've been using the phrase "NixOS Foundation CUDA Team" in prose, which is a mouthful, and picked `cuda-ng` arbitrarily here. Could make it `NixOS NVIDIA Team`, that's probably the most factual?

If Flox=Board=SC wants to claim "authority" to dictate that a Nixpkgs team member must stop their work and give way to a new competing team wishing pursue a different (competing) mission but under the old name for the sake of saving Flox=Board's reputation for the n'th time, the SC must also admit claiming authority over the committer list and the technical direction of Nixpkgs.

The SC should think carefully about what do they mean when they say they "removed" someone from "the CUDA Team": which of the two CUDA Teams do they mean, the `{SomeoneSerge}` "CUDA Team" pursuing "support for Accelerated SciComp" and pushing for self-employed maintainers, or the competing `{connorbaker, dhoffer, glepage, yoriksar}` "CUDA Team" pursuing "`cudaPackages` and mistral libraries" and pushing for employed-only maintainers? They need to answer for themselves, who precisely are they to decide that one is real and the other is not, that `{SomeoneSerge}` did not exist and has no right to self-determination or should abandon its mission.

Fundamentally, the time bomb was left by the NCA.
