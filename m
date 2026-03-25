From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?NixOS_26.05_=E2=80=93_Release_schedule?=
Date: Wed, 25 Mar 2026 14:23:58 +0000
Message-ID: <503391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503391
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, we are @yayayayaka and @jopejoe1, the [release managers](https://nixos.github.io/release-wiki/Release-Managers.html) for NixOS 26.05 ("Yarara").

We are also happy to work with @NotAShelf and @bryanhonof, who will be the [release editors](https://nixos.github.io/release-wiki/Release-Editors.html) for this NixOS release.

Below you can find the release calendar up to the planned release at the end of May 2026. If something feels unclear to you, don't hesitate to reach out, we appreciate questions, feedback and suggestions. We are here to guide the process and make sure this will be a great release for all of us. You can contact us in the [release management matrix room](https://matrix.to/#/#nixos-release-management:nixos.org).

These dates may still change slightly. The decision on how many staging cycles will happen will be made later. When a step is done, it will be announced under this issue or with a separate GitHub issue or [discourse](https://discourse.nixos.org/) post.

<table>
<thead>
  <tr>
    <th>Done?</th>
    <th>Date (UTC)</th>
    <th>Branches Affected</th>
    <th>Events</th>
  </tr>
</thead>
<tbody>
  <tr>
    <td>✅ #504935</td>
    <td>2026-03-30 07:00</td>
    <td></td>
    <td>Start discussion about “Feature Freeze &amp; Release Blockers” with
ecosystems maintainers</td>
  </tr>
  <tr>
    <td>✅</td>
    <td>2026-04-13 07:00</td>
    <td>All branches</td>
    <td>Restrict breaking changes to Release Critical Packages</td>
  </tr>
  <tr>
    <td>✅</td>
    <td>2026-04-27 07:00</td>
    <td>All branches</td>
    <td>Restrict all breaking changes with the exception of updates to
    desktop environment</td>
  </tr>
  <tr>
    <td>✅ #517946</td>
    <td rowspan="2">2026-05-04 07:00</td>
    <td>`master`</td>
    <td>Wait for `staging-next` merge into `master`,
    begin first `staging-next` cycle</td>
  </tr>
  <tr>
    <td>✅ #516381</td>
    <td>`master`</td>
    <td>Begin Zero Hydra Failures campaign</td>
  </tr>
  <tr>
    <td></td>
    <td rowspan="3">2026-05-11 07:00</td>
    <td><del>`master`</del></td>
    <td><del>Wait for first `staging-next` merge into
    `master`; begin second `staging-next` cycle</del></td>
  </tr>
  <tr>
    <td>✅</td>
    <td>`staging`, `staging-26.05`</td>
    <td>Perform staging branch-off</td>
  </tr>
  <tr>
    <td>✅</td>
    <td>`staging`</td>
    <td>Unrestrict all breaking changes; new changes will not be present in
    the release</td>
  </tr>
  <tr>
    <td>✅ #517946</td>
    <td rowspan="9"><del>2026-05-18</del> 2026-05-24 11:00</td>
    <td>`master`</td>
    <td>Wait for <del>second</del> `staging-next` merge into
    `master`</td>
  </tr>
  <tr>
    <td>✅</td>
    <td>`staging-next`</td>
    <td>Unrestrict all breaking changes; new changes will not be present in
    the release</td>
  </tr>
  <tr>
    <td>✅</td>
    <td>`master`, `release-26.05`</td>
    <td>Perform Branch-off, create release channels, create new beta /
    unstable tags</td>
  </tr>
  <tr>
    <td></td>
    <td>`master`</td>
    <td>Mark failing packages as broken</td>
  </tr>
  <tr>
    <td>✅</td>
    <td>`master`, `release-26.05`</td>
    <td>Create the release branch and tags</td>
  </tr>
  <tr>
    <td>✅</td>
    <td>`release-26.05`</td>
    <td>Create release channels</td>
  </tr>
  <tr>
    <td>✅</td>
    <td>`master`, `release-26.05`</td>
    <td>Fixes need to use the “backport” workflow to arrive in the
    release</td>
  </tr>
  <tr>
    <td>✅</td>
    <td>`master`</td>
    <td>Unrestrict all breaking changes; new changes will not be present in
    the release</td>
  </tr>
  <tr>
    <td>✅</td>
    <td>`release-26.05`</td>
    <td>Prepare for release, finish remaining issues</td>
  </tr>
  <tr>
    <td>✅</td>
    <td><del>2026-05-25</del> 2026-05-30 07:00</td>
    <td>`release-26.05`</td>
    <td>**Release!** Marks the end of the Zero Hydra Failures
    campaign.</td>
  </tr>
  <tr>
    <td>✅</td>
    <td><del>2026-06-01 16:00</del> 2026-06-03 18:00</td>
    <td></td>
    <td>Release Retrospective, everyone is invited to give feedback!</td>
  </tr>
  <tr>
    <td>✅</td>
    <td>2026-07-02 07:00</td>
    <td></td>
    <td>End of life cleanup</td>
  </tr>
</tbody>
</table>

---
GitHub: https://github.com/NixOS/nixpkgs/issues/503391
