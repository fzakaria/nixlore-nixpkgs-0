From: "cryptk" <cryptk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_rocmPackages_7.1.1_=E2=86=92_7.2.0?=
Date: Tue, 10 Feb 2026 19:24:02 +0000
Message-ID: <484525.c3880234047@nixpkgs.nixlore.dev>
In-Reply-To: <484525@nixpkgs.nixlore.dev>
References: <484525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484525#issuecomment-3880234047
X-GitHub-Login: cryptk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm currently building ROCm 7.2.0 from #484792, once that is done (wish me luck, see you in a couple of days, lol) I'll test and see if I can still replicate stability issues with gfx1151. Once I do, I'll then integrate the patches for rocm-runtime from #489098 to see if things improve.

Once that is done and I know that a stable state is possible, I can bring the system back to ROCm 7.1.1 but with the patches in #489098 to see if the stability remains.

I have a decent way to replicate the stability issues, but it does take a while. If I have frigate generate AI descriptions of clips against Ollama on that system, typically within just a couple of hours, stability issues will happen and the model will stop processing on the GPU and fallback to the CPU.

Worst case, I can run ComfyUI which seems pretty adept at exposing the issues.
