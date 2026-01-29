From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci: pin @actions/artifact to 5.0.3
Date: Thu, 29 Jan 2026 21:39:52 +0000
Message-ID: <485118.r3725192489@nixpkgs.nixlore.dev>
In-Reply-To: <485118@nixpkgs.nixlore.dev>
References: <485118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485118#pullrequestreview-3725192489
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looking at the release times for 5.0.3 and 6.0.0 on [npmjs.com](https://www.npmjs.com/package/@actions/artifact?activeTab=versions) and the related [commits](https://github.com/actions/toolkit/commits/main/packages/artifact), currently the only change we roll back is https://github.com/actions/toolkit/pull/2266.

While I didn't test it, I'd say we should merge this soon as all recent CI jobs are red.

In the future, can we use a lock file for actions or pin every dependency similarly to this?

Reviewed-by: gepbird <gepbird@users.noreply.github.com>
