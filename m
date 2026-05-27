From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] erlang: 27.3.4.11 -> 27.3.4.12, 28.5 -> 28.5.0.1, 29.0 -> 29.0.1
Date: Wed, 27 May 2026 19:04:22 +0000
Message-ID: <524836.c4557789096@nixpkgs.nixlore.dev>
In-Reply-To: <524836@nixpkgs.nixlore.dev>
References: <524836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524836#issuecomment-4557789096
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, adding patchShebangs gives this instead:

```
/build/source/make/check_ex_doc
Could not find ex_doc!
make[6]: *** [/build/source/make/doc.mk:70: check_ex_doc] Error 1
```
