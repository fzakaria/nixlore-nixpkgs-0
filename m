From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bustedCheckHook: init
Date: Thu, 22 Jan 2026 22:15:34 +0000
Message-ID: <481930.c3787017198@nixpkgs.nixlore.dev>
In-Reply-To: <481930@nixpkgs.nixlore.dev>
References: <481930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481930#issuecomment-3787017198
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a question about how to expose busted running with nlua and without.

I used initially a `testWithNlua = true` attribute but I changed it to enable `nlua`  when it's available (with a possibility to disable it).
