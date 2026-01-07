From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] betteralign: init at 0.8.3
Date: Wed, 07 Jan 2026 16:03:52 +0000
Message-ID: <469257.c3719590285@nixpkgs.nixlore.dev>
In-Reply-To: <469257@nixpkgs.nixlore.dev>
References: <469257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469257#issuecomment-3719590285
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 469257`
Commit: [`931adbdbc727f26a9bf34a51e5f89b3d09c1b118`](https://github.com/NixOS/nixpkgs/commit/931adbdbc727f26a9bf34a51e5f89b3d09c1b118) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/931adbdbc727f26a9bf34a51e5f89b3d09c1b118..pull/469257/head))
Merge: [`7d1268216a331aa99cbd5f5269ee5fa303a3f037`](https://github.com/NixOS/nixpkgs/commit/7d1268216a331aa99cbd5f5269ee5fa303a3f037)

Logs: https://github.com/Aleksanaa/nixpkgs-review-gha/actions/runs/20787453388

---
### `aarch64-linux`

  :x: 1 package failed to build:

- betteralign

---

Error logs: `aarch64-linux`

betteralign
<pre>        +▷_······[0]func()
         }

         type·Issue43233·struct·{·//·want·&quot;struct·with·88·pointer·bytes·could·be·80&quot;
        +▷AllowedEvents·[]*string·//·allowed·events
        +▷BlockedEvents·[]*string·//·blocked·events
         ▷APIVersion····string····`mapstructure:&quot;api_version&quot;`
         ▷BaseURL·······string····`mapstructure:&quot;base_url&quot;`
         ▷AccessToken···string····`mapstructure:&quot;access_token&quot;`
        -▷AllowedEvents·[]*string·//·allowed·events
        -▷BlockedEvents·[]*string·//·blocked·events
         }

        You can run &#x27;go test . -update&#x27; to automatically update testdata/src/a/a_amd64.go.golden to the new expected value.&#x27;

FAIL
FAIL	github.com/dkorunic/betteralign	1.588s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- betteralign

---

Error logs: `aarch64-darwin`

betteralign
<pre>        +▷_······[0]func()
         }

         type·Issue43233·struct·{·//·want·&quot;struct·with·88·pointer·bytes·could·be·80&quot;
        +▷AllowedEvents·[]*string·//·allowed·events
        +▷BlockedEvents·[]*string·//·blocked·events
         ▷APIVersion····string····`mapstructure:&quot;api_version&quot;`
         ▷BaseURL·······string····`mapstructure:&quot;base_url&quot;`
         ▷AccessToken···string····`mapstructure:&quot;access_token&quot;`
        -▷AllowedEvents·[]*string·//·allowed·events
        -▷BlockedEvents·[]*string·//·blocked·events
         }

        You can run &#x27;go test . -update&#x27; to automatically update testdata/src/a/a_amd64.go.golden to the new expected value.&#x27;

FAIL
FAIL	github.com/dkorunic/betteralign	3.262s
FAIL</pre>
