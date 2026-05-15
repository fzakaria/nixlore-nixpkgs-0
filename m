From: "mulatta" <mulatta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix build for blast on darwin
Date: Fri, 15 May 2026 14:08:08 +0000
Message-ID: <520365.r4298688976@nixpkgs.nixlore.dev>
In-Reply-To: <520365@nixpkgs.nixlore.dev>
References: <520365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520365#pullrequestreview-4298688976
X-GitHub-Login: mulatta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi, thanks for your contribution!
I've reviewed and left some comments. 

Also, for commits and commit convention, 
1. Please squash these commits into one logical change, following [CONTRIBUTING.md#commit-conventions](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions). The nixfmt-only commit should not stay separate. Also please avoid informal wording like "who cares?" in  messages.
2. A single commit such as "blast: fix build on aarch64-darwin" with a body explaining the Darwin history (#61430), OpenMP decision, and conftest cleanup would be easier to review.
