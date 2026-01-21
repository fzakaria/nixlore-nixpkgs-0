From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] metalang99: init at 1.13.5, datatype99: init at 1.6.5, slice99: init at 0.7.8, interface99: init at 1.0.2
Date: Wed, 21 Jan 2026 20:22:52 +0000
Message-ID: <482412.c3780993906@nixpkgs.nixlore.dev>
In-Reply-To: <482412@nixpkgs.nixlore.dev>
References: <482412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482412#issuecomment-3780993906
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does anyone know a way to force `datatype99` be dependent on `metalang99`?  Right now, it's just using a `subsitutionInPlace` of the header file path.
