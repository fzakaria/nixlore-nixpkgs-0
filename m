From: "yunfachi" <yunfachi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] lib.types.mkOptionType: add support for extensibility
Date: Fri, 03 Oct 2025 15:52:44 +0000
Message-ID: <447536.c3366261860@nixpkgs.nixlore.dev>
In-Reply-To: <447536@nixpkgs.nixlore.dev>
References: <447536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447536#issuecomment-3366261860
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I couldn't find a test where an extended-type is type-merged with a non-extended type.

Added this test in c60e8d00eab8e53faf3b89d521ee7e9c3ff68ed7.
I'm not very familiar with type-merging - does this test look fine to you?

> Have you tested with the example from the issue? Might be good to add both as a test

Tested it manually and got:
```
error: Always fails. No value allowed.
```

I've added it to the `option-type-merging-with-add-check.nix` in the fb77660b00e660ef39199808b32067f986fbdf6c.
