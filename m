From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] espanso: 1.4.0 -> 1.4.1
Date: Wed, 02 Sep 2026 21:47:17 +0000
Message-ID: <559275.c5516892524@nixpkgs.nixlore.dev>
In-Reply-To: <559275@nixpkgs.nixlore.dev>
References: <559275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559275#issuecomment-5516892524
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

error is due to API Rate limit:
```
GET /orgs/NixOS/teams/nixpkgs-committers/members?per_page=100 - 403 with id 0F42:54CBC:16A4745:499E2AD:6A98956E in 314ms
Notice: Processed 1 PRs, 0 Issues, made 7 API requests and downloaded 0 artifacts.
Error: Labeling #559275 failed.
    at handle (file:///home/runner/work/nixpkgs/nixpkgs/ci/github-script/bot.js:677:13)
    at async file:///home/runner/work/nixpkgs/nixpkgs/ci/github-script/bot.js:690:7
    at async default (file:///home/runner/work/nixpkgs/nixpkgs/ci/github-script/withRateLimit.js:57:5)
    at async default (file:///home/runner/work/nixpkgs/nixpkgs/ci/github-script/bot.js:688:3)
    at async eval (eval at callAsyncFunction (/home/runner/work/_actions/actions/github-script/3a2844b7e9c422d3c10d287c895573f7108da1b3/dist/index.js:64949:16), <anonymous>:4:1)
    at async main (/home/runner/work/_actions/actions/github-script/3a2844b7e9c422d3c10d287c895573f7108da1b3/dist/index.js:65100:20) {
  [cause]: RequestError [HttpError]: API rate limit exceeded for installation ID 57884664. If you reach out to GitHub Support for help, please include the request ID 0F42:54CBC:16A4745:499E2AD:6A98956E and timestamp 2026-09-02 21:30:22 UTC. For more on scraping GitHub and how it may affect your rights, please review our Terms of Service (https://docs.github.com/en/site-policy/github-terms/github-terms-of-service) - https://docs.github.com/en/rest/using-the-rest-api/getting-started-with-the-rest-api#rate-limiting
```
