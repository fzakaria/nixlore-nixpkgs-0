From: "EdamAme-x" <EdamAme-x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pentect: init at 0.0.16
Date: Sun, 02 Aug 2026 09:12:09 +0000
Message-ID: <548362.c5156773672@nixpkgs.nixlore.dev>
In-Reply-To: <548362@nixpkgs.nixlore.dev>
References: <548362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548362#issuecomment-5156773672
X-GitHub-Login: EdamAme-x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build pentect

Retry after disabling only rten-gemm's optional AVX-512 VNNI dispatch on LLVM 21; AVX2 remains available. Automation disclosure: OpenAI Codex (GPT-5) assisted in preparing this request; I reviewed it before posting.
