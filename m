From: "mattdale77" <mattdale77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: qtwebengine on darwin
Date: Mon, 08 Dec 2025 10:06:10 +0000
Message-ID: <433314.c3626077496@nixpkgs.nixlore.dev>
In-Reply-To: <433314@nixpkgs.nixlore.dev>
References: <433314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433314#issuecomment-3626077496
X-GitHub-Login: mattdale77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I discovered this. I had to take out jellyfin to make it build.
Ultimately Qt 5 is end of life and it won't be fixed. There is a PR to upgrade jellyfin to Qt6 so until that happens it'll have to be left out.

On Mon, 8 Dec 2025, at 3:33 AM, Mio wrote:
> mio-19 left a comment (NixOS/nixpkgs#433314) I am just upgrading to 25.11 from 25.5 and I still get a related error related to a bunch of CVEs . The patch above should be applied to 25.11 so maybe it'
> *DuckDuckGo* removed one tracker. More <https://duckduckgo.com/-hGyvyiXmf6u7VQd9sTh6kcEsdlr7DOVN-QgYdcXstB-z2P3VT9AkDzyTAsbZlWTQmFmHRBgq7RAosQAz-3ZpBBh2CIJfl9v7slt7AtZEWA7qWkpVhpWYmq9oKz70AeFKaqpKrIVAwQAkC3J3T4gQadMdbmNcAeEVZ7M4TeCJ27h6yIxBZkTzFrg3shU7es15wdqd7qV6cI_puF2hqIVwr06cvWTcIu01sMWIM8F6NUMu3k3Q9YS1h9kiXkKE3hJcAE9Vn4B3e1iq-n4U-rdxtGE9uhh138UwyAOc1fgIfrIXjN1JlVCXiS8Yh1X0-wMcrdhknoeRxxw8cmbIOJaQvDcXvQPiRDLpmpLGs9SVeJdMPX7N9TAn5H-EF14Xz5Int0uzLw2cWkYzeO-yJybb9rO3azEuyK-_dLfjXQErrssdivPrraAfHYQvqTcww9bIRJGzga3RiUNTuR9lmuay5Vo7YuXVcYGDaizd8-vtLkKR-6b6j_OAT5qeCFu-VuApjiJp0rgM>
> Report Spam <https://duckduckgo.com/-hGyvyiXmf6u7VQd9sTh6kcEsdlr7DOVN-QgYdcXstB-z2P3VT9AkDzyTAsbZlWTQmFmHRBgq7RAosQAz-3ZpBBh2CIJfl9v7slt7AtZEWA7qWkpVhpWYmq9oKz70AeFKaqpKrIVAwQAkC3J3T4gQadMdbmNcAeEVZ7M4TeCJ27h6yIxBZkTzFrg3shU7es15wdqd7qV6cI_puF2hqIVwr06cvWTcIu01sMWIM8F6NUMu3k3Q9YS1h9kiXkKE3hJcAE9Vn4B3e1iq-n4U-rdxtGE9uhh138UwyAOc1fgIfrIXjN1JlVCXiS8Yh1X0-wMcrdhknoeRxxw8cmbIOJaQvDcXvQPiRDLpmpLGs9SVeJdMPX7N9TAn5H-EF14Xz5Int0uzLw2cWkYzeO-yJybb9rO3azEuyK-_dLfjXQErrssdivPrraAfHYQvqTcww9bIRJGzga3RiUNTuR9lmuay5Vo7YuXVcYGDaizd8-vtLkKR-6b6j_OAT5qeCFu-VuApjiJp0rgM>
> *mio-19* left a comment (NixOS/nixpkgs#433314) <https://github.com/NixOS/nixpkgs/issues/433314#issuecomment-3624483135>
>> I am just upgrading to 25.11 from 25.5 and I still get a related error related to a bunch of CVEs . The patch above should be applied to 25.11 so maybe it's not fixed?
>>
>> I'm still building with --impure so I can't reproduce right now but I'll come back to this with the relevant output
>>
> The patch doesn't fix CVE The patch fixes building problem when insecure packages are allowed
>
> —
> Reply to this email directly, view it on GitHub <https://github.com/NixOS/nixpkgs/issues/433314#issuecomment-3624483135>, or unsubscribe <https://github.com/notifications/unsubscribe-auth/ABNPJ57CLCT7JD5LPRSUKU34ATWSNAVCNFSM6AAAAACDY46TBGVHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMZTMMRUGQ4DGMJTGU>.
> You are receiving this because you commented.Message ID: ***@***.***>
>
