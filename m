From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gemini-cli: build bundle, 0.30.0 -> 0.31.0
Date: Tue, 24 Feb 2026 16:47:36 +0000
Message-ID: <493475.c3953399601@nixpkgs.nixlore.dev>
In-Reply-To: <493475@nixpkgs.nixlore.dev>
References: <493475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493475#issuecomment-3953399601
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had considered switching to a build bundle, but ultimately decided to keep the current implementation that includes `node_modules` for the following reasons:

* Switching to build bundles would require special handling of npm dependencies related to node addons. It looks a little troublesome. I haven't debugged it in detail yet.
* There needs to be an implementation that aligns with the implementation of `npm install @google/gemini-cli`. Fortunately, this version without bundles seems to behave consistently with `npm install @google/gemini-cli` and `npx @google/gemini-cli`.
