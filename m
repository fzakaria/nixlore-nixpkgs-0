From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.vllm: 0.15.1 -> 0.16.0
Date: Sat, 07 Mar 2026 23:17:19 +0000
Message-ID: <490175.c4017618689@nixpkgs.nixlore.dev>
In-Reply-To: <490175@nixpkgs.nixlore.dev>
References: <490175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490175#issuecomment-4017618689
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ROCm version is hitting `:1:hip_fatbin.cpp           :689 : 153000054572 us: [pid:99164 tid: 0x7f39ac353780] No compatible code objects found for: gfx90a:sramecc+:xnack-, value of
  HIP_FORCE_SPIRV_CODEOBJECT: 0` at runtime on Instinct MI210, still root causing.
