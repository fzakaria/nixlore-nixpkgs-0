From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/immich: fix matplotlib warning in machine-learning; python314Packages.rapidocr: fix compatibility with Immich
Date: Thu, 28 May 2026 19:50:09 +0000
Message-ID: <522428.c4567655506@nixpkgs.nixlore.dev>
In-Reply-To: <522428@nixpkgs.nixlore.dev>
References: <522428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522428#issuecomment-4567655506
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did not verify this but it could be https://github.com/deepinsight/insightface/blob/658b034e7fc0f4b08a01e11347b6118d8d04c76b/python-package/insightface/model_zoo/model_zoo.py#L12C7-L12C17 through one of these

```
 ➜ rg insightface /nix/store/4vbxdwgrd147zm1haakg960cap4scg0a-immich-machine-learning-2.7.5/ | command rg import
/nix/store/4vbxdwgrd147zm1haakg960cap4scg0a-immich-machine-learning-2.7.5/lib/python3.13/site-packages/immich_ml/models/facial_recognition/detection.py:from insightface.model_zoo import RetinaFace
/nix/store/4vbxdwgrd147zm1haakg960cap4scg0a-immich-machine-learning-2.7.5/lib/python3.13/site-packages/immich_ml/models/facial_recognition/recognition.py:from insightface.model_zoo import ArcFaceONNX
/nix/store/4vbxdwgrd147zm1haakg960cap4scg0a-immich-machine-learning-2.7.5/lib/python3.13/site-packages/immich_ml/models/facial_recognition/recognition.py:from insightface.utils.face_align import norm_crop
```
