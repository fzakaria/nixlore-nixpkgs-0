From: "lennartmueh" <lennartmueh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CONTRIBUTING: unclear wording about AI policy in PULL_REQUEST_TEMPLATE.md
Date: Sat, 24 Oct 2026 09:20:15 +0000
Message-ID: <578223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578223
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not clear what [the checkmark for new PRs about the AI policy means](https://github.com/NixOS/nixpkgs/blob/b669121333cc979d62b16f625397ce196081ed9e/.github/PULL_REQUEST_TEMPLATE.md?plain=1#L17):

```
- [ ] Follows the [automation/AI policy].
```

"Follows" is vague. Should you check the checkmark every time thus acknowledging you read it or only if you used AI?

I guess it's the former, others understood it differently. The AI policy itself does not explain the checkmark, but does ask for transparency. There could be the misunderstanding: that the checkmark would be one part of making the usage transparent.

But you can follow the AI policy without using AI.

The [checkmarks for new issues](https://github.com/NixOS/nixpkgs/blob/master/.github/ISSUE_TEMPLATE/01_bug_report.yml?plain=1#L155C1-L156C25) are much easier to comprehend:

```
- label: "I assert that I have read the automation/AI policy and that this issue report complies with it."
  required: true
```

This could be another reason apart from the order (see #572612) why people don't check the checkmark.

Pinging @emilazy since you co-authored the policy. Thanks a lot by the way, it was much needed! :)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/578223
