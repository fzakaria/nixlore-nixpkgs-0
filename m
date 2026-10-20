From: "merrkry" <merrkry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] t3code: provide Linux headless browser libraries
Date: Tue, 20 Oct 2026 19:21:39 +0000
Message-ID: <575675.c6299302474@nixpkgs.nixlore.dev>
In-Reply-To: <575675@nixpkgs.nixlore.dev>
References: <575675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575675#issuecomment-6299302474
X-GitHub-Login: merrkry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iamanaws Interpreter fix requires either 1. we package the browser, which further requires the browser version tied to a t3code version. I am not sure if that's the expected behavior. 2. We wrap some sort of script that auto patches on download (like rustup?), which I think is pretty fragile. Both feels too hacky...
