From: "paperdigits" <paperdigits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] treewide: fix (some of) the ilmbase fallout
Date: Wed, 01 Apr 2026 14:59:24 +0000
Message-ID: <505471.c4170708432@nixpkgs.nixlore.dev>
In-Reply-To: <505471@nixpkgs.nixlore.dev>
References: <505471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505471#issuecomment-4170708432
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, thanks for the explanation!

On March 31, 2026 11:24:38 PM PDT, K900 ***@***.***> wrote:
>K900 left a comment (NixOS/nixpkgs#505471)
>
>https://github.com/NixOS/nixpkgs/pull/501924 flagged ilmbase as insecure properly, which broke eval of all of these packages that don't even actually use it.
>
>re: darktable: it was me that added the comment, so I know it's safe to remove. Should have been a separate commit though, my bad.
>
>-- 
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/505471?email_source=notifications&email_token=AAARQ4ZD3VPAH352BNVYNVT4TSY2NA5CNFSNUABFM5UWIORPF5TWS5BNNB2WEL2JONZXKZKDN5WW2ZLOOQXTIMJWG44DAOBVGU32M4TFMFZW63VQOJSXM2LFO5PXEZLROVSXG5DFMSSWK5TFNZ2LK4DSL5RW63LNMVXHIX3POBSW4X3DNRUWG2Y#issuecomment-4167808557
>You are receiving this because your review was requested.
>
>Message ID: ***@***.***>
