From: "inomish" <inomish@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wails3: init at 3.0.0-alpha2.106
Date: Tue, 30 Jun 2026 16:44:29 +0000
Message-ID: <528511.c4845866079@nixpkgs.nixlore.dev>
In-Reply-To: <528511@nixpkgs.nixlore.dev>
References: <528511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528511#issuecomment-4845866079
X-GitHub-Login: inomish
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the suggestion. However, we should not split this into `wails_2` and `wails_3`. In Nixpkgs, parallel major versions are reserved for runtime ecosystems like Python or PostgreSQL where other packages depend on specific versions. Wails is a standalone Go CLI application that compiles into a self-contained binary, so it does not impact other packages. Furthermore, Wails v3 is still in alpha/beta. Following the precedent set by tools like Tauri, we will simply update the main wails attribute directly once v3 stabilizes upstream. Users who need older versions for specific projects can pin them using flakes.

Alright, I'll close this PR, thanks for the feedback
