From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] apache-airflow: 2.10.5 -> 3.1.6
Date: Mon, 22 Dec 2025 11:46:13 +0000
Message-ID: <434461.c3681719124@nixpkgs.nixlore.dev>
In-Reply-To: <434461@nixpkgs.nixlore.dev>
References: <434461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434461#issuecomment-3681719124
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the reason for creating a separate package instead of updating the existing `apache-airflow` to v3.x?

AF developers support both branches for a while (I googled EOL in Apr 2026), thus why I didn't wipe the 2.x package, I created a PR updating the 2.x as well (it probably needs similar fixes as this one https://github.com/NixOS/nixpkgs/pull/396544).

Thanks for review, though I believe not many people will use AF from nixpkgs since it's available via Docker and uv, lack of people's attention made me think on dropping the PR :smiling_face_with_tear:

Now it fails due to change in pnpm stuff, testing locally now
