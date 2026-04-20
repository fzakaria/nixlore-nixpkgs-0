From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermostLatest: 11.5.1 -> 11.5.3
Date: Mon, 20 Apr 2026 08:28:52 +0000
Message-ID: <511552.c4279026956@nixpkgs.nixlore.dev>
In-Reply-To: <511552@nixpkgs.nixlore.dev>
References: <511552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511552#issuecomment-4279026956
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://docs.mattermost.com/product-overview/mattermost-v11-changelog.html#release-v11-5-feature-release

High severity security fixes. 

FYI: Once we get the new (11.6) update (just came out), we're going to push Mattermost in unstable to mattermostLatest before breaking changes are restricted. I want to release NixOS 26.05 with 11.7 which is a new ESR and should be out by release day.

Otherwise we'll ship 26.05 with an ESR that will expire while 26.05 is out, which would be unfortunate.

![Screenshot_20260420_011703_Firefox.jpg](https://github.com/user-attachments/assets/e6b60599-508f-4a00-b702-777529dfef8a)
