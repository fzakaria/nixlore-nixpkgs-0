From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zls_0_17: init at 0.17.0; zig, zls: default to 0.17
Date: Mon, 19 Oct 2026 21:41:32 +0000
Message-ID: <575750.c6278023157@nixpkgs.nixlore.dev>
In-Reply-To: <575750@nixpkgs.nixlore.dev>
References: <575750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575750#issuecomment-6278023157
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In theory yes, but as explained above, the reason why zig_0_17 already
exists is because zls 0.17 wasn't released yet when I created #569523
<https://github.com/NixOS/nixpkgs/pull/569523>. If it had existed at that
time, I would have done the same as in #509719
<https://github.com/NixOS/nixpkgs/pull/509719> (i.e. create {zig,zls}_0_17 and
update the defaults).

I’ll be honest with you I just want to be able to use zls 17 (I could add
it to my personal packages but then I need to remember to switch to the
nixpkg one in the future lol).

But that being said I’m okay with this way too. I just don’t want it too
sit for awhile while every package using zig is fixed

On Mon, Oct 19, 2026 at 1:50 PM Felix Bargfeldt ***@***.***>
wrote:

> *Defelo* left a comment (NixOS/nixpkgs#575750)
> <https://github.com/NixOS/nixpkgs/pull/575750#issuecomment-6277012124>
>
> Could we split this pr into one pr that adds zls 17 and another pr that
> changes the defaults and addresses breakage. I think adding zls 17 w/o
> changing the default makes sense since zig 17 already exists and the
> default is zig 16.
>
> In theory yes, but as explained above, the reason why zig_0_17 already
> exists is because zls 0.17 wasn't released yet when I created #569523
> <https://github.com/NixOS/nixpkgs/pull/569523>. If it had existed at that
> time, I would have done the same as in #509719
> <https://github.com/NixOS/nixpkgs/pull/509719> (i.e. create {zig,zls}_0_17
> and update the defaults).
>
> remove [the default zig and zls] and effectively force everyone to be
> explicit about the version they want.
>
> I like this idea.
>
> I think this is also the way I would prefer.
>
> cc @RossComputerGuy <https://github.com/RossComputerGuy> @moni-dz
> <https://github.com/moni-dz> @einetuer <https://github.com/einetuer>
> @jmbaur <https://github.com/jmbaur> (zig + zls maintainers)
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/575750?email_source=notifications&email_token=A3QHV6M4YCWXVGQBELFCCFT5UZ5ABA5CNFSNUABFM5UWIORPF5TWS5BNNB2WEL2JONZXKZKDN5WW2ZLOOQXTMMRXG4YDCMRRGI2KM4TFMFZW63VHMNXW23LFNZ2KKZLWMVXHJLDGN5XXIZLSL5RWY2LDNM#issuecomment-6277012124>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/A3QHV6LTKPDTWWSYHVWPXTL5UZ5ABAVCNFSNUABDKJSXA33TNF2G64TZHM2DKNBSG4YTMO2JONZXKZJ3GU4TCNBQHE4DGOBTUF3AE>
> .
> Triage notifications, keep track of coding agent tasks and review pull
> requests on the go with GitHub Mobile for iOS
> <https://github.com/notifications/mobile/ios/A3QHV6OLX5H2MVCYWHUHQJD5UZ5ABA5CNFSNUABFM5UWIORPF5TWS5BNNB2WEL2JONZXKZKDN5WW2ZLOOQXTMMRXG4YDCMRRGI2KM4TFMFZW63VHMNXW23LFNZ2KKZLWMVXHJKTGN5XXIZLSL5UW64Y>
> and Android
> <https://github.com/notifications/mobile/android/A3QHV6MDXHTMUX2I2KVNU5T5UZ5ABA5CNFSNUABFM5UWIORPF5TWS5BNNB2WEL2JONZXKZKDN5WW2ZLOOQXTMMRXG4YDCMRRGI2KM4TFMFZW63VHMNXW23LFNZ2KKZLWMVXHJLTGN5XXIZLSL5QW4ZDSN5UWI>.
> Download it today!
> You are receiving this because you commented.Message ID:
> ***@***.***>
>
