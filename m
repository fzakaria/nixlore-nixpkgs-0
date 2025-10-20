From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.amdsmi: fix libdrm runtime loading and set mainProgram
Date: Mon, 20 Oct 2025 13:16:47 +0000
Message-ID: <453793.c3422027728@nixpkgs.nixlore.dev>
In-Reply-To: <453793@nixpkgs.nixlore.dev>
References: <453793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453793#issuecomment-3422027728
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, it's already wrapped by `wrapPythonProgramsIn` so this is double wrapped. Add those wrapper args to `makeWrapperArgs`?
