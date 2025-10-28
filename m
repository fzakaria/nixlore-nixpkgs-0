From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: drop darwin workarounds for infrec
Date: Tue, 28 Oct 2025 09:53:10 +0000
Message-ID: <456131.c3455539979@nixpkgs.nixlore.dev>
In-Reply-To: <456131@nixpkgs.nixlore.dev>
References: <456131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456131#issuecomment-3455539979
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I did not do any builds, yet, but if the results so far seem alright, I'd fix the remaining CI issues and do a bootstrap. (Edit: currently building..)

I tried on the community builder, but hit openssl test errors in the sandbox. I gave up, because @emilazy assured me that we don't need rebuilds for this kind of fix. She also mentioned that this is heavily confusing and she would certainly *expect* infrec here.
