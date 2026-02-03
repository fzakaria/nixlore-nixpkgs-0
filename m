From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix(meld): fix double wrapping
Date: Tue, 03 Feb 2026 10:09:23 +0000
Message-ID: <486500.c3840357209@nixpkgs.nixlore.dev>
In-Reply-To: <486500@nixpkgs.nixlore.dev>
References: <486500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486500#issuecomment-3840357209
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> double wrapping was leading to inconsistent GTK/GIO environment setup, which can potentially cause crashes in headless environments

That does not make sense. The C wrappers are deterministic and
merging/splitting them into multiple layers should not have any noticeable
effect.

Furthermore, Meld is a graphical application so running it headless is not
supposed to work.
