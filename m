From: "sadorowo" <sadorowo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] invidious: pass configuration in INVIDIOUS_CONFIG as YAML
Date: Tue, 21 Oct 2025 14:09:55 +0000
Message-ID: <448855.c3426882161@nixpkgs.nixlore.dev>
In-Reply-To: <448855@nixpkgs.nixlore.dev>
References: <448855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448855#issuecomment-3426882161
X-GitHub-Login: sadorowo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/user-attachments/assets/14a2a206-ad8f-436b-b2b8-959360e84946
It seems that this error is unrelated to this issue. It's related to Invidious sighelper. For some reason it isn't listening on port 2999

(By the way, NixOS module for invidious companion still isn't implemented. I guess we're waiting for native Deno build tool?)
