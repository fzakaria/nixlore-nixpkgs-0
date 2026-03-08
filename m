From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.opentelemetry-{api, instrumentation}: bump
Date: Sun, 08 Mar 2026 22:13:46 +0000
Message-ID: <489017.c4020128444@nixpkgs.nixlore.dev>
In-Reply-To: <489017@nixpkgs.nixlore.dev>
References: <489017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489017#issuecomment-4020128444
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

opentelemetry-instrumentation was updated to 0.61b0, opentelemetry-api to 1.40.0

I wonder why doesn't it auto-update, given that it has  `passthru.updateScript = opentelemetry-api.updateScript;` specified
