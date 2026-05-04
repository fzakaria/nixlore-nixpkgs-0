From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Drop `resholve` to unblock Python 2.7 removal
Date: Mon, 04 May 2026 13:48:37 +0000
Message-ID: <515180.c4371578584@nixpkgs.nixlore.dev>
In-Reply-To: <515180@nixpkgs.nixlore.dev>
References: <515180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515180#issuecomment-4371578584
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This looks like a vibecoded POSIX-facing shell with a specific kind of "Comprehensive" test suite. I'd be astonished if it's fit for purpose.
> 
> Only reason why I mentioned it, because it export sh parser/ast as a library. I feel is enough good for PoC. Would do some research on it as well, unless [@qweered](https://github.com/qweered) would be faster

I understand, and I'm just mentioning the strong negative quality signals I see. 

A PoC of the simplest behavior against a trivial script is easy.  I think I wrote that fraction of resholve in an evening. I don't recall it taking long for Figsoda to write a rust "inspired by" project on the treesitter parser in late 2022. 

POSIX shell and bash are both hard to get right, and most large real world shell programs/libraries tend to have at least something out in the tail of weird dynamic behavior and valid syntax patterns that are rare in trivial scripts. 

Oil/osh has a few thousand syntax tests and is regularly tested on over a million lines of wild shell. The rush repo says the word Comprehensive a lot, but the test suite's pretty thin.
