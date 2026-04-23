From: "philocalyst" <philocalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pumpkin: init at 0-unstable-2026-03-05
Date: Thu, 23 Apr 2026 19:39:48 +0000
Message-ID: <512627.c4307347377@nixpkgs.nixlore.dev>
In-Reply-To: <512627@nixpkgs.nixlore.dev>
References: <512627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512627#issuecomment-4307347377
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the suggestion, yeah I should have added clarification: They pin Rust to 1.95 which isn't in Nixpkgs (as of RIGHT NOW).

▰▰▰▰▰
Miles Wirth 🙃

> From: Acid Bong ***@***.***>
> Sent: 23 April 2026 11:55
> To: NixOS/nixpkgs ***@***.***>
> Cc: Miles Wirht ***@***.***>, Author ***@***.***>
> Subject: Re: [NixOS/nixpkgs] pumpkin: init at unstable-2026-03-05 (PR #512627)

>@acid-bong commented on this pull request.
>
>
>
>>
>
>version string must start with a digit, and, if no tags are present, it should be a zero: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning
>```suggestion
>  version = "0-unstable-2026-03-05";
>```
>
>>
>
>also why such an old entry? they made a bunch of commits in April as well
>
>-- 
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/512627?email_source=notifications&email_token=A3MQBNCPDYAWSFR74LAVN6T4XJRJ5A5CNFSNUABKM5UWIORPF5TWS5BNNB2WEL2QOVWGYUTFOF2WK43UKJSXM2LFO4XTIMJWGUYDENRUHA42M4TFMFZW63VGMF2XI2DPOKSWK5TFNZ2L24DSL5ZGK5TJMV3V63TPORUWM2LDMF2GS33OONPWG3DJMNVQ#pullrequestreview-4165026489
>You are receiving this because you authored the thread.
>
>Message ID: ***@***.***>
