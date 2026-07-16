From: "samueldr-at-cyberus" <samueldr-at-cyberus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freerdp: 3.27.1 -> 3.29.0
Date: Thu, 16 Jul 2026 19:45:21 +0000
Message-ID: <542231.c4995932011@nixpkgs.nixlore.dev>
In-Reply-To: <542231@nixpkgs.nixlore.dev>
References: <542231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542231#issuecomment-4995932011
X-GitHub-Login: samueldr-at-cyberus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR handles the following security issues:

| GHSA                | CVE            | Fixed in |
|---------------------|----------------|----------|
| GHSA-8jj2-67pg-j6mg | *(n/a)*        | 3.29.0   |
| GHSA-43hh-p3vw-hfx3 | *(n/a)*        | 3.29.0   |
| GHSA-ph3q-f9w8-7jf3 | *(n/a)*        | 3.29.0   |
| GHSA-5wr6-8m8j-3h7f | *(n/a)*        | 3.29.0   |
| GHSA-89c6-jjrw-96h4 | *(n/a)*        | 3.29.0   |
| GHSA-qrxx-7g3c-j6w3 | *(n/a)*        | 3.29.0   |
| GHSA-78jj-45vh-jpm5 | *(n/a)*        | 3.29.0   |
| GHSA-pfxq-3qmw-8vjx | *(n/a)*        | 3.29.0   |
| GHSA-v89x-pc32-hqr7 | *(n/a)*        | 3.29.0   |
| GHSA-vxp3-7g6q-rq2w | *(n/a)*        | 3.29.0   |
| GHSA-33gg-h66j-3697 | *(n/a)*        | 3.29.0   |
| GHSA-34hq-hwjw-q8v3 | *(n/a)*        | 3.29.0   |
| GHSA-2c6r-4pr4-9x8m | *(n/a)*        | 3.29.0   |
| GHSA-mwwh-mhp9-q7vm | *(n/a)*        | 3.29.0   |
| GHSA-whq8-c3v3-p8v8 | *(n/a)*        | 3.29.0   |
| GHSA-hgj8-g595-wfc6 | *(n/a)*        | 3.29.0   |
| GHSA-8v6m-2cmc-chx9 | *(n/a)*        | 3.29.0   |
| GHSA-8xqm-wp3f-rfp9 | *(n/a)*        | 3.29.0   |
| GHSA-jm8r-22j6-4m4v | *(n/a)*        | 3.29.0   |
| GHSA-cj9v-h4hq-29jr | *(n/a)*        | 3.29.0   |
| GHSA-qmvw-52ph-q5pv | *(n/a)*        | 3.29.0   |
| GHSA-v5wf-j8j4-77h7 | CVE-2026-57156 | 3.28.0   |
| GHSA-47fr-jw86-c3fj | CVE-2026-57157 | 3.28.0   |
| GHSA-mp3f-59pg-c5pp | CVE-2026-57158 | 3.28.0   |
| GHSA-v64m-xxfw-hrv6 | CVE-2026-63117 | 3.28.0   |
| GHSA-f27x-frr8-j9hc | *(n/a)*        | 3.28.0   |
| GHSA-72j9-356v-88xq | *(n/a)*        | 3.28.0   |
| GHSA-9g22-w2gr-vcmp | *(n/a)*        | 3.28.0   |
| GHSA-pjqx-v446-x7fc | *(n/a)*        | 3.28.0   |
| GHSA-rq8f-9xjh-pr3m | *(n/a)*        | 3.28.0   |

Since 26.05 is on 3.27.1, an automated backport should work fine. Can you (or anyone who can) add the associated backport label? Thanks!
