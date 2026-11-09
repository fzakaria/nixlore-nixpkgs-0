From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fresh-editor: add missing oniguruma to fix build
Date: Mon, 09 Nov 2026 15:29:39 +0000
Message-ID: <585026.c6743948065@nixpkgs.nixlore.dev>
In-Reply-To: <585026@nixpkgs.nixlore.dev>
References: <585026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585026#issuecomment-6743948065
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Before](https://github.com/kachick/nixpkgs-reviewing-workspace/actions/runs/42507322388/job/128812686429#step:6:3964)

```
test result: ok. 2686 passed; 0 failed; 2 ignored; 0 measured; 2 filtered out; finished in 7.65s
```

[After](https://github.com/kachick/nixpkgs-reviewing-workspace/actions/runs/42639474464/job/129236466220#step:8:3961)

```
test result: ok. 2683 passed; 0 failed; 2 ignored; 0 measured; 5 filtered out; finished in 15.29s
```

The filtered 3 tests are only show in before [log](https://github.com/kachick/nixpkgs-reviewing-workspace/actions/runs/42507322388/job/128812686429#step:6:2426)

```
test services::release_checker::tests::test_update_checker_api_before_result ... ok
test services::release_checker::tests::test_update_checker_detects_new_version ... ok
test services::release_checker::tests::test_update_checker_no_update_when_current ... ok
```
