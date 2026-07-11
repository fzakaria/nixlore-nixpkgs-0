From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] deno: 2.8.3 -> 2.9.2
Date: Sat, 11 Jul 2026 09:26:56 +0000
Message-ID: <539847.c4944341432@nixpkgs.nixlore.dev>
In-Reply-To: <539847@nixpkgs.nixlore.dev>
References: <539847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539847#issuecomment-4944341432
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> seems problematic on aarch builds
> 
> https://github.com/stepbrobd/inc/actions/runs/29131802684/job/86488865892?pr=297
> 
> https://github.com/stepbrobd/inc/actions/runs/29131802684/job/86488865904?pr=297

Thanks for the info. The darwin linker permission error is expected and happens when you build with sandboxing, don't ask me why. Hydra built it already as well.

In the logs to aarch64-linux, I don't really see an error message, only that it failed. I have no access to such a machine myself, but I threw it on https://github.com/Mynacol/nixpkgs-review-gha/actions/runs/29147310310/job/86530959454 to hopefully get faster and more detailed information.
Edit: Hydra built aarh64-linux successfully: https://hydra.nixos.org/build/337297891.
