From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nodejs 20 EOL
Date: Fri, 01 May 2026 03:27:08 +0000
Message-ID: <515284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515284
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Node.js 20.x reached upstream end-of-life on 2026-04-30 ([release schedule](https://nodejs.org/en/about/previous-releases)). It has been marked as insecure in #511784, and we want to remove the `nodejs_20` package soon. The following packages still reference it:

- [x] cdktn-cli (@deejayem) https://github.com/NixOS/nixpkgs/pull/515563
- [x] dashy-ui (@therealgramdalf) #513946
- [x] dependency-track (@e1mo, @xanderio) https://github.com/NixOS/nixpkgs/pull/539270 https://github.com/NixOS/nixpkgs/pull/532670
- [x] e-search (@qzylinra) dropped
- [x] gitlab (@NixOS/gitlab) #515348 
  - [x] backport #516353
- [x] github-runner (@veehaitch, @kfollesdal, @aanderse, @zimbatm) https://github.com/NixOS/nixpkgs/pull/524856
  - [x] backport
- [x] isso (@fgaz) #515781
- [x] jellyfin-web (@nyanloutre, @minijackson, @purcell, @jojosch)  https://github.com/NixOS/nixpkgs/pull/515337
- [x] mainsail (@lovesegfault, @wulfsta) https://github.com/NixOS/nixpkgs/pull/518024
- [x] matrix-appservice-discord (@euxane) https://github.com/NixOS/nixpkgs/pull/529299
- [x] open-stage-control (unmaintained, already `broken = true`) https://github.com/NixOS/nixpkgs/pull/516266
- [x] openspec (@kalbasit, @superherointj) https://github.com/NixOS/nixpkgs/pull/515866
- [x] paisa (@skowalak) https://github.com/NixOS/nixpkgs/pull/517265
- [x] peertube (@immae, @izorkin, @stevenroose) https://github.com/NixOS/nixpkgs/pull/515594
- [x] scanservjs (@chayleaf) https://github.com/NixOS/nixpkgs/pull/518019
- [x] send (@moraxyc, @MrSom3body) https://github.com/NixOS/nixpkgs/pull/515607
- [x] slskd (@ppom, @melvyn2, @getchoo) https://github.com/NixOS/nixpkgs/pull/515341
- [x] snyk (@momeemt) https://github.com/NixOS/nixpkgs/pull/518072
- [x] taler-wallet-core (@NixOS/ngi) https://github.com/NixOS/nixpkgs/pull/515750
- [x] tandoor-recipes-frontend (@jvanbruegge, @ryand56) https://github.com/NixOS/nixpkgs/pull/515361
- [x] elm https://github.com/NixOS/nixpkgs/pull/516267
- [x] redisinsight (@TomaSajt, @NixOS/redis) https://github.com/NixOS/nixpkgs/pull/532715

Prior work: #166440 #293172 #357971 #511784

---
GitHub: https://github.com/NixOS/nixpkgs/issues/515284
