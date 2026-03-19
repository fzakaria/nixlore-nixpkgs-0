From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Benzene to maintainer list
Date: Thu, 19 Mar 2026 01:53:53 +0000
Message-ID: <501196.r3972133602@nixpkgs.nixlore.dev>
In-Reply-To: <501196@nixpkgs.nixlore.dev>
References: <501196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501196#pullrequestreview-3972133602
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi, is it preferred to avoid adding yourself in the maintainer list if you are not maintaining anything. Since you want to add a package, you can submit it in the same pr as the one you are declaring yourself within the maintainer list.

For this make sure to split the commits adequately:
- `maintainers: add Benzene`
- `moomoo: init at ...`

I suggest repurposing this pr to add the package your are planning to submit, this way you only need to add the new commit (and reword the current one)
