From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.cudnn: 9.13.0 -> 9.22.0
Date: Mon, 11 May 2026 20:23:19 +0000
Message-ID: <517764.c4424808940@nixpkgs.nixlore.dev>
In-Reply-To: <517764@nixpkgs.nixlore.dev>
References: <517764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517764#issuecomment-4424808940
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I misread your message =\ But OK, we haven't got _any_ Jetson hardware anyway xD

On 11 May 2026 20:21:51 UTC, Someone ***@***.***> wrote:
>SomeoneSerge left a comment (NixOS/nixpkgs#517764)
>
>Of course, that is only if we care about Thor. And given that we haven't got any Thor hardware in the first place...
>
>On 11 May 2026 15:57:32 UTC, Connor Baker ***@***.***> wrote:
>>@ConnorBaker requested changes on this pull request.
>>
>>We can’t do the upgrade across the board because it doesn’t support pre-Thor Jetson :(
>>
>>You’ll need to keep the old one and condition the version to use based on whether pre-Thor capabilities are requested (I believe I did something similar for TensorRT elsewhere in the file).
>>
>>
>>
>
>
