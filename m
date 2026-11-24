From: "mtul0729" <mtul0729@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] siyuan: 3.8.2 -> 3.8.12
Date: Tue, 24 Nov 2026 11:06:43 +0000
Message-ID: <576868.c7129670428@nixpkgs.nixlore.dev>
In-Reply-To: <576868@nixpkgs.nixlore.dev>
References: <576868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576868#issuecomment-7129670428
X-GitHub-Login: mtul0729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

3.8.12 has been released, so the branch is now at 923bd4a (title and body updated).

- `ocr-inprocess.patch` is gone: 3.8.12's kernel loads onnxruntime in-process on Linux
  (`kernel/model/ocr_worker_inprocess_linux.go`, upstream issues/21555), so the 3.8.11-only
  patch and the `go_1_26` worker build are no longer needed.
- The diff is now 4 files, all under `pkgs/by-name/si/siyuan/`; `ocr-assets.json` is
  byte-identical to the v3.8.12 tag.

The verification note above still stands, and I will follow up here with the review result.

Prepared with CodeBuddy Code 2.171.0 (Hy4-Preview) and Codex CLI 0.164.0-0.170.0 (GPT-5,
DeepSeek-V4.1-Flash); reviewed before submission.
