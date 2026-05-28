From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simplelogin-cli: init at 0.3.0
Date: Thu, 28 May 2026 20:22:16 +0000
Message-ID: <525121.c4567890346@nixpkgs.nixlore.dev>
In-Reply-To: <525121@nixpkgs.nixlore.dev>
References: <525121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525121#issuecomment-4567890346
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please review the guidelines, I think it is relatively clear. 

> Is the package ready for general use? We don't want to include projects that are too immature or are going to be abandoned immediately. In case of doubt, check with upstream.

This is currently unclear as it has been around for two months. But I would err on the side of it being met, as the author has been relatively consistent over those two months.

> Does the project have a clear license statement? 

Yes

> How realistic is it that it will be used by other people?

This is the main one, this project is basically unknown so there is no evidence that it should be added to Nixpkgs. Adding it to your NUR would be much better.

> Is the software actively maintained upstream? 

So far yes, but this is an application that could have CVE (though it is too small to realistically have any now). It is unclear how they would respond, or if security is a focus. 

> Are you willing to maintain the package? 

I assume you are, so that is met. 

For low traffic project like this, NUR is the perfect use case. If the package does take-off, then adding it to Nixpkgs would make more sense.
