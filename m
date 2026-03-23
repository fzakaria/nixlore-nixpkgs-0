From: "Knuspii" <Knuspii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rido: init at 0.7.0
Date: Mon, 23 Mar 2026 08:20:51 +0000
Message-ID: <501576.r3990029425@nixpkgs.nixlore.dev>
In-Reply-To: <501576@nixpkgs.nixlore.dev>
References: <501576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501576#pullrequestreview-3990029425
X-GitHub-Login: Knuspii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested this using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).
- [x] **Builds successfully** on `x86_64-linux`.
- [ ] **Basic checks**:
  - `rido "10" "English (United States)" "x86_64"` outputs `Could not parse JSON: missing field ProductDownloadOptions at line 1 column 112`
  
It seems like the JSON response from Microsoft's API can't be parsed correctly at the moment. Or did I do something wrong?
