From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {tor,mullvad}-browser: 16.0 -> 16.0.1
Date: Tue, 10 Nov 2026 14:44:45 +0000
Message-ID: <586067.c6770347035@nixpkgs.nixlore.dev>
In-Reply-To: <586067@nixpkgs.nixlore.dev>
References: <586067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586067#issuecomment-6770347035
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

okay, they were fast, confirmed we're good. the issue was that zlib was now picking up a dynamic library instead of a static library, but linux releases use the dynamic library anyway, so we're good.
