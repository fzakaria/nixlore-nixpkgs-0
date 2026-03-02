From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: add type signature to some of the functions and normalize existing ones
Date: Mon, 02 Mar 2026 18:46:41 +0000
Message-ID: <495873.r3877907077@nixpkgs.nixlore.dev>
In-Reply-To: <495873@nixpkgs.nixlore.dev>
References: <495873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495873#pullrequestreview-3877907077
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for engineering all the types. I know its a pain. So thanks for doing it :) 

I would like to note some minor things for style consistency:
We should probably add some better styleguide if not already described in the [doc/contributing](https://github.com/NixOS/nixpkgs/blob/master/doc/README.md#writing-function-documentation)

- Section ordering: Examples before Types: 
    - Examples are concrete, types are abstract: readers understand a concrete usage example faster than a type signature.
- Type variables:
    - Concrete types start with uppercase: Int, String, Map, Bool, Derivation                                              
    - Type variables start with lowercase: a, b, k, v, m     
- If we use `Map` should we also use `List` instead of `[]` ?


EDIT:

Made a PR for the ordering: https://github.com/NixOS/nixpkgs/pull/495918
Reordering should probably be done later once we discussed and merged the style-rules.
