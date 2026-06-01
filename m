From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentelemetry-collector: add preBuild check to catch stale sourceHash
Date: Mon, 01 Jun 2026 13:08:47 +0000
Message-ID: <525828.r4401429253@nixpkgs.nixlore.dev>
In-Reply-To: <525828@nixpkgs.nixlore.dev>
References: <525828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525828#pullrequestreview-4401429253
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi @pjz 

We have a template for Pull Requests which we require you use rather than writing something ad-hoc.
That template would also raise to your attention general contributing guidance but also has a specific checkbox for following our [AI Policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) (you'd need to make some adjustments to comply).

---

Addressing the contents of the change:
The version mismatch was due to the builder being updated out of sync with the base source for the resulting collectors.
#510912

AFAICT check you're proposing would only work if a new record was added to `manifest.yaml` between version changes. I don't think it'd be consistent enough to include.

---

If you need an updated copy of `opentelemetry-collector` or `opentelemetry-collector-contrib` you can grab the latest fixed releases off master while we wait for the changes to progress to the unstable channels.
