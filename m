From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/github-script/commits: allow reason for not cherry-picking
Date: Wed, 13 Aug 2025 13:10:40 +0000
Message-ID: <433387.r3115958488@nixpkgs.nixlore.dev>
In-Reply-To: <433387@nixpkgs.nixlore.dev>
References: <433387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433387#pullrequestreview-3115958488
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> We still treat the review as "changes requested", because it would be very complicated and noisy to handle two different categories of reviews, some with requested changes and some with comments only.

Bit unfortunate, but seems good to me!

> An alternative would be to not show this review at all.

This seems like it could easily be abused. I'm okay with the bot posting a short message[^1] copy-pasting my reason why the commit isn't cherry-picked. We need to be notified if the commits aren't in `master`.

---

The code changes look okay at a glance to me, but JavaScript is beyond my realm of capabilities. I couldn't tell you if there are bugs hiding in the changes. The overall design looks excellent, though!

[^1]: I'm assuming the bot won't write the full message. Everything below should be omitted from the `No-Cherry-Picks` message:
<blockquote>Please follow the [backporting guidelines](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests) and cherry-pick with the -x flag. This requires changes to the unstable master and staging branches first, before backporting them. Occasionally, it is not possible to cherry-pick exactly the same patch. This most frequently happens when resolving merge conflicts or when updating minor versions of packages which have already advanced to the next major on unstable. If you need to merge this PR despite the warnings, please [dismiss](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/reviewing-changes-in-pull-requests/dismissing-a-pull-request-review) this review shortly before merging. Hint: The full diffs are also available in the [runner logs](https://github.com/NixOS/nixpkgs/actions/runs/16767118617/job/47474471092?pr=431344) with slightly better highlighting.<blockquote/>

Reviewed-by: SigmaSquadron <SigmaSquadron@users.noreply.github.com>
