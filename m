From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stm32cubeide{,_1_19_0}: init at 2.1.1/1.19.0
Date: Thu, 30 Apr 2026 06:10:16 +0000
Message-ID: <514430.c4350092872@nixpkgs.nixlore.dev>
In-Reply-To: <514430@nixpkgs.nixlore.dev>
References: <514430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514430#issuecomment-4350092872
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update, much like `stm32cubemx`, `stm32cubeide` downloads a copy of chromium to `~/.stm32cubeide/.jx-browser-7.41.4/Chromium`, which it needs for authentication with MyST. The primary use of this is downloading firmware, which can be fixed by following https://community.st.com/t5/stm32cubeide-mcus/stmcube-ide-does-not-log-in-to-myst/td-p/712402, but this isn't clear. I've experimented with copying the stm32cubemx FHSEnv, but that doesn't seem to immediately work. Need to investigate more.
