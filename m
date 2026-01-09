From: "nadir-ishiguro" <nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_icloudpd_1.31.0_=E2=86=92_1.32.2?=
Date: Fri, 09 Jan 2026 11:44:22 +0000
Message-ID: <478381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478381
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Package name

icloudpd

### Upstream version

1.32.2

### Nixpkgs version

1.31.0

### Changelog

https://github.com/icloud-photos-downloader/icloud_photos_downloader/releases/tag/v1.32.2

### Additional context

I think some tests are failing. I personally just disabled them, so we have:

```
        disabledTests = [
          # touches network
          "test_autodelete_photos"
          "test_download_autodelete_photos"
          "test_retry_delete_after_download_session_error"
          "test_retry_fail_delete_after_download_session_error"
          "test_retry_delete_after_download_internal_error"
          "test_autodelete_photos_dry_run"
          "test_retry_fail_delete_after_download_internal_error"
          "test_autodelete_invalid_creation_date"
          "test_folder_structure_de_posix"
          "test_missing_directory"
        ];
```

Not sure if that's ideal

### Notify maintainers

@anpin

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package update does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28update%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%229.needs%3A+package+%28update%29%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/478381
