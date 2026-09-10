From: "Parry-97" <Parry-97@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unsloth-desktop: add updateScript, fix runtime gaps; 0.1.804-beta -> 0.1.806-beta
Date: Thu, 10 Sep 2026 21:36:26 +0000
Message-ID: <560589.c5625771005@nixpkgs.nixlore.dev>
In-Reply-To: <560589@nixpkgs.nixlore.dev>
References: <560589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560589#issuecomment-5625771005
X-GitHub-Login: Parry-97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the Tauri binary uses WebKitGTK, could you please provide the file resulting from `WEBKIT_DEBUG=Network unsloth-desktop 2>&1 | tee webkit-debug.log`, to understand the webview's network requests logs on the PR build. Since environment downloads are successful, I have reason to believe the issues might lie there, as it is the one performing the requests to huggingface.co, unable to do so though whereas the python backend is fine.
