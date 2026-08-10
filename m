From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-task: 3.48.0 -> 3.52.0
Date: Mon, 10 Aug 2026 21:28:14 +0000
Message-ID: <549166.c5246247037@nixpkgs.nixlore.dev>
In-Reply-To: <549166@nixpkgs.nixlore.dev>
References: <549166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549166#issuecomment-5246247037
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previous build failures on Darwin are related to sandbox due to `panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: bind: operation not permitted [recovered, repanicked]`, hence this PR is updated to ignore these tests on all Darwin archs.
