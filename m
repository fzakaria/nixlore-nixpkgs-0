From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-pgrx: expose generic helper as separate file & use versionCheckHook
Date: Sun, 31 May 2026 13:24:57 +0000
Message-ID: <526051.c4586817178@nixpkgs.nixlore.dev>
In-Reply-To: <526051@nixpkgs.nixlore.dev>
References: <526051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526051#issuecomment-4586817178
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want Nixpkgs to expose the builder function, it should be done as a proper interface, i.e. a top-level attribute. Just putting this as a separate file and then relying on being able to import that file directly downstream is bound to break, because nobody expects this to be an interface that should be kept.
