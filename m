From: "Lunkentuss" <Lunkentuss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kftray: 0.27.30 -> 0.27.33
Date: Thu, 24 Sep 2026 20:04:38 +0000
Message-ID: <566014.c5821364309@nixpkgs.nixlore.dev>
In-Reply-To: <566014@nixpkgs.nixlore.dev>
References: <566014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566014#issuecomment-5821364309
X-GitHub-Login: Lunkentuss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for taking the time to look at this.

> I'm curious btw, did you actually use nixpkgs-update, or was it the output of an llm? The description did not match what i'm used to from r-ryantm

No LLM was involved in generating this input and yes I ran nixpkgs-update locally. I ran the following

```bash
nixpkgs-update update "kftray 0.27.30 0.27.33"
```

that is without the `--pr` flag. Then I copied the markdown from stdout manually. nixpkgs-update were built from source and I used the following in my environment:

- export GITHUB_TOKEN="$(gh auth token)"
- ~/.config/hub contained `user: lunkentuss`

My guess is that nixpkgs-update writes the output differently if it's in the CI system with the default r-ryantm user, or something. I'm not sure, this is my first time running the cli so I might have been doing something wrong.
